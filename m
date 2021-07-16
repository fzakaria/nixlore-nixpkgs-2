From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkcut does not start CUPS print jobs
Date: Fri, 16 Jul 2021 08:16:46 +0000
Message-ID: <130351.c881265559@nixpkgs.nixlore.dev>
In-Reply-To: <130351@nixpkgs.nixlore.dev>
References: <130351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130351#issuecomment-881265559
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, your workaround is not as nice as using cups, since Inkcut improperly handles the lp0 (parallel) and serial is not an option for my cutter. Cups handles the jobs properly, if the vinyl cutter is powered off half-way through a job it will not continue to send and buffer the job, it will halt the job and consider it done. So it's just a better method than to give Inkcut direct access to lp0.
