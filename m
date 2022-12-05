From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderc: 2021.0 -> 2022.4
Date: Mon, 05 Dec 2022 14:26:14 +0000
Message-ID: <204643.c1337460607@nixpkgs.nixlore.dev>
In-Reply-To: <204643@nixpkgs.nixlore.dev>
References: <204643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204643#issuecomment-1337460607
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if release notes are needed for this? On the one hand it's a simple package upgrade but on the other hand the upstream `shaderc` doesn't seem to offer much compatibility. The reason I made this update in the first place is that one of the API functions was renamed breaking inter-version compatibility.
