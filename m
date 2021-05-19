From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python tests executed on source instead of artifacts
Date: Wed, 19 May 2021 18:35:29 +0000
Message-ID: <123561.c844366123@nixpkgs.nixlore.dev>
In-Reply-To: <123561@nixpkgs.nixlore.dev>
References: <123561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123561#issuecomment-844366123
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why `preCheck = "pushd $out/${python.sitePackages}"` doesn't work for us?
