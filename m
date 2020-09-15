From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cri-o: 1.18.3 -> 1.19.0
Date: Tue, 15 Sep 2020 07:34:50 +0000
Message-ID: <98033.c692526912@nixpkgs.nixlore.dev>
In-Reply-To: <98033@nixpkgs.nixlore.dev>
References: <98033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98033#issuecomment-692526912
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can remove `sed -i '/version.buildDate/d' Makefile` and `socat` from the wrapper?
