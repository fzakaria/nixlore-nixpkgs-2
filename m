From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: use resholvePackage
Date: Fri, 04 Feb 2022 08:03:48 +0000
Message-ID: <157641.c1029741019@nixpkgs.nixlore.dev>
In-Reply-To: <157641@nixpkgs.nixlore.dev>
References: <157641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157641#issuecomment-1029741019
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest splitting the commit into 2 to facilitate review and understanding later on:
- 1 commit to cleanup the file (I can see you are changing spaces in many places, I also see addition of `lib.`)
- 1 commit to introduce the semantic change you want to introduce
