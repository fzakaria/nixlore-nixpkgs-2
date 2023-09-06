From: "huszm" <huszm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Wed, 06 Sep 2023 07:52:53 +0000
Message-ID: <243448.c1707848027@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1707848027
X-GitHub-Login: huszm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this problem after upgrading flutter and upgrading some packages,
after hours from searching i got nothing to fix this problem, but i fixed the problem by the following steps:

 1. Delete `ios` folder.
 2. Go back to last `ios` folder before upgrading flutter from local or remote repo and copy it.
 3. Just paste the folder in root flutter project folder
