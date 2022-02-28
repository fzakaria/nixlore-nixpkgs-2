From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] survex: 1.2.44 -> 1.4.1
Date: Mon, 28 Feb 2022 20:19:35 +0000
Message-ID: <160899.c1054628060@nixpkgs.nixlore.dev>
In-Reply-To: <160899@nixpkgs.nixlore.dev>
References: <160899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160899#issuecomment-1054628060
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python is not a runtime dependency here, it's only needed during the build of the software because the project uses [one Python script](https://github.com/ojwb/survex/blob/master/src/igrf2c.py) to transform IGRF data.
