From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "fhsUserEnv" does not work since last upgrade
Date: Sat, 29 May 2021 05:13:09 +0000
Message-ID: <124710.c850772150@nixpkgs.nixlore.dev>
In-Reply-To: <124710@nixpkgs.nixlore.dev>
References: <124710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124710#issuecomment-850772150
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generally buildFHSUserEnv is used to launch another process. This is just throwing `fhs` on a shell.
