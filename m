From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup unit fails if borg issues any warnings
Date: Sat, 22 Apr 2023 11:51:28 +0000
Message-ID: <177733.c1518624466@nixpkgs.nixlore.dev>
In-Reply-To: <177733@nixpkgs.nixlore.dev>
References: <177733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177733#issuecomment-1518624466
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just encountered this again, I would be in favor of your patch @mweinelt which is a OK bandaid solution, I reread https://github.com/borgbackup/borg/issues/6379 and the solution seems to have "individual files retries", uncertain how does it look like in Borgbackup 2+ though.
