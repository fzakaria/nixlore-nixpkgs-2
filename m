From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mongodb-6_0: init at 6.0.1
Date: Sat, 10 Sep 2022 20:00:10 +0000
Message-ID: <190548.c1242796859@nixpkgs.nixlore.dev>
In-Reply-To: <190548@nixpkgs.nixlore.dev>
References: <190548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190548#issuecomment-1242796859
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure that this will not work for darwin due to SDK incompatibilities. The currently used default SDK is quite old and I already stumbled across incompatible SDKs at mongoldb v5. So I would suggest tagging this accordingly.
