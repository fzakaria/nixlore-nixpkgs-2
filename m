From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] space-station-14-launcher: init at 0.20.5
Date: Fri, 24 Mar 2023 22:50:52 +0000
Message-ID: <222941.c1483539606@nixpkgs.nixlore.dev>
In-Reply-To: <222941@nixpkgs.nixlore.dev>
References: <222941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222941#issuecomment-1483539606
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it its the init of the module and still a open PR you should merge the formating and space-station-14 init commits. You can do that with something like that.

The hash in git commit is the one of the commit you want ot amend to and the one in git rebase is the one before you changed anything in the git history.
I just put in example values ^^
```
git commit --fixup amend:06b0cf0241f 
git rebase -i --autosquash 33c9fd85e52
```
