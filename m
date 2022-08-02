From: "dlouzan" <dlouzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 15.2.0 -> 15.2.1
Date: Tue, 02 Aug 2022 11:36:51 +0000
Message-ID: <183282.c1202368014@nixpkgs.nixlore.dev>
In-Reply-To: <183282@nixpkgs.nixlore.dev>
References: <183282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183282#issuecomment-1202368014
X-GitHub-Login: dlouzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm I'm confused as to what would happen then if no rebuild is triggered:

- Will the wrong version be used, so it will be as it was never updated, even if the metadata says so?
- Or will it use the right version but then later will fail when trying to use it because it wouldn't match? 
- Or will everything work even if no proper hash validation was done?
- ...

Thanks for the input!
