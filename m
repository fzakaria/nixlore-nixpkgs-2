From: "naveensrinivasan" <naveensrinivasan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pin actions to a full length commit SHA
Date: Sun, 03 Oct 2021 16:47:31 +0000
Message-ID: <140301.c932986182@nixpkgs.nixlore.dev>
In-Reply-To: <140301@nixpkgs.nixlore.dev>
References: <140301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140301#issuecomment-932986182
X-GitHub-Login: naveensrinivasan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How many updates will cause this? If we blindly merge all dependabot updates we gain nothing than more work for us. Also I think at least for GitHubs own actions we don't want to pin them to get important updates they might do on their side to reflect API changes etc.

> How many updates will cause this?
I agree with the concern about updates. The other side is you are oblivious to critical updates. Now it gives you the information you can act on whether or not to. 

Why don't you want to get the GitHub-owned actions? 
Ideally, it shouldn't change. But what happens if they get compromised, this will protect that case.
