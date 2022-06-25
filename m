From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup unit fails if borg issues any warnings
Date: Sat, 25 Jun 2022 22:10:13 +0000
Message-ID: <177733.c1166369674@nixpkgs.nixlore.dev>
In-Reply-To: <177733@nixpkgs.nixlore.dev>
References: <177733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177733#issuecomment-1166369674
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

borg documentation states that exit code 1 is only used to signal that warnings have happened, exit code 2 is used for errors. maybe we should just wrap borg in the module to treat 0 and 1 as success?
