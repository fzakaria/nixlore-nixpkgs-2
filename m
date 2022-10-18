From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: don't error out if the directory inside the archive starts with a "."
Date: Tue, 18 Oct 2022 09:18:21 +0000
Message-ID: <191355.c1282076314@nixpkgs.nixlore.dev>
In-Reply-To: <191355@nixpkgs.nixlore.dev>
References: <191355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191355#issuecomment-1282076314
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whats stopping this from getting merged?

That'd be the test case and

```
fn=$(cd "$unpackDir" && echo *)
```
