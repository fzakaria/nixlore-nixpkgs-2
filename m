From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop 1.11.35 broken due to shader compilation issues
Date: Thu, 20 Jul 2023 13:20:45 +0000
Message-ID: <244486.c1643916313@nixpkgs.nixlore.dev>
In-Reply-To: <244486@nixpkgs.nixlore.dev>
References: <244486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244486#issuecomment-1643916313
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After talking to a few others, known workarounds so far (pick one):
- `rm -rf ~/.config/Element/GPUCache`
- Disable GPU: https://github.com/vector-im/element-desktop/issues/1029#issuecomment-1632688224

Related issue: https://github.com/vector-im/element-desktop/issues/1029
