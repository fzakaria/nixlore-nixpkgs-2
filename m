From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nsncd: 23.05 regression compared to 22.11
Date: Sun, 14 Jan 2024 12:36:46 +0000
Message-ID: <218813.c1890941066@nixpkgs.nixlore.dev>
In-Reply-To: <218813@nixpkgs.nixlore.dev>
References: <218813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218813#issuecomment-1890941066
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the details!

Could this be the Google PAM module segfaulting and crashing the Nsncd daemon?

Is Nsncd generating any useful logs? Is it crashing when you see this error? (`journalctl -u nscd` to access the logs)

(I do not use gcloud, I cannot diagnose this by myself :( )
