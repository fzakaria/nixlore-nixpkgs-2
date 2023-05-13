From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl_1_1 mark as insecure/remove before 23.05 branchoff
Date: Sat, 13 May 2023 00:13:12 +0000
Message-ID: <210452.c1546456540@nixpkgs.nixlore.dev>
In-Reply-To: <210452@nixpkgs.nixlore.dev>
References: <210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1546456540
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hadoop does not support openssl 3 yet. Skein, dask-yarn and spark are all downstream of that. A quick scan of the jira suggests that openssl 3 support is not being worked on yet either. I've asked for access to the jira to open an issue. There is a good chance it won't get fixed by September.
