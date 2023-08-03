From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextflow 22.10.6 : cannot connect to internet
Date: Thu, 03 Aug 2023 13:45:21 +0000
Message-ID: <224242.c1664013197@nixpkgs.nixlore.dev>
In-Reply-To: <224242@nixpkgs.nixlore.dev>
References: <224242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224242#issuecomment-1664013197
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
This issue is still here and only occurs with buildFSHEnv. Adding curl in targetPkgs did not fix it but show a 403 error.
I haven't found a way to fix that at the moment, so I'm using a patched version of nextflow without buildFSHEnv.
