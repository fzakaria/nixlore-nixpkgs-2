From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeFileSync: No GSettings schemas are installed on the system
Date: Thu, 23 Mar 2023 16:29:27 +0000
Message-ID: <222755.c1481508013@nixpkgs.nixlore.dev>
In-Reply-To: <222755@nixpkgs.nixlore.dev>
References: <222755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222755#issuecomment-1481508013
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does adding `wrapGAppsHook` to `nativeBuildInputs` work for you?
