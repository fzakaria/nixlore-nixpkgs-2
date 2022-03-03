From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Thu, 03 Mar 2022 14:33:12 +0000
Message-ID: <162491.c1058102217@nixpkgs.nixlore.dev>
In-Reply-To: <162491@nixpkgs.nixlore.dev>
References: <162491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162491#issuecomment-1058102217
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

marking as draft as I don't have time to look at test failures right now.
I'd like to finish getting siskin to work first, after another look there are other cloud modules that might be useful (although I don't know if required); it might make sense to regroup them in a "siskin" suboption as they appear specific from what I can see (protocols not made into XEP yet)... but I still haven't gotten it to work yet, and it looks like prosody's fault (it's not sending jingles in push messages) -- I'll be asking the prosody list for help.
