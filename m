From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searx: 0.17.0 -> 0.18.0
Date: Tue, 12 Jan 2021 18:28:03 +0000
Message-ID: <109114.c758851130@nixpkgs.nixlore.dev>
In-Reply-To: <109114@nixpkgs.nixlore.dev>
References: <109114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109114#issuecomment-758851130
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke the uWSGI support in the NixOS module.
I see a `ValueError: Empty module name`, but nothing else. I'm currently bisecting.
