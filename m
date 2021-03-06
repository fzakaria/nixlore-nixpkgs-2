From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nginx is not serving files
Date: Sat, 06 Mar 2021 10:20:07 +0000
Message-ID: <115208.c791907844@nixpkgs.nixlore.dev>
In-Reply-To: <115208@nixpkgs.nixlore.dev>
References: <115208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115208#issuecomment-791907844
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked. I wish it were so simple. I set all folders to `777` and the problem still persists. They are all owned by the user `services.nginx.user`. Moreover, this used to work and there were no changes of any sort to the filesystem that could affect anything. I'm trying to figure out whether I have added something that might interfere with Nginx...
