From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lemmy 0.17.3 crashes with "Couldn't run DB Migrations"
Date: Fri, 09 Jun 2023 20:49:31 +0000
Message-ID: <236890.c1585111306@nixpkgs.nixlore.dev>
In-Reply-To: <236890@nixpkgs.nixlore.dev>
References: <236890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236890#issuecomment-1585111306
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly, it's failing on that permissions error bit `Jun 09 23:46:10 matej70 postgres[61791]: [61791] ERROR:  permission denied: "RI_ConstraintTrigger_a_16639" is a system trigger`
