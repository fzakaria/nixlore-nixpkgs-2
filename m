From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxGTK30: rewrite
Date: Sat, 26 Feb 2022 18:45:11 +0000
Message-ID: <157690.c1052445023@nixpkgs.nixlore.dev>
In-Reply-To: <157690@nixpkgs.nixlore.dev>
References: <157690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157690#issuecomment-1052445023
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Assuming you have `master` and `staging-next` branches pointing to the nixpkgs repo.) You would need to run
```
git checkout master
git pull
git checkout staging-next
git pull
git merge master
```
Then resolve the conflicts (marked using `<<<<<<<` in the files)

Then run `git add` for the affected files, `git commit` and finally `git push`.
