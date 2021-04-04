From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 04 Apr 2021 09:12:55 +0000
Message-ID: <118312.c813000589@nixpkgs.nixlore.dev>
In-Reply-To: <118312@nixpkgs.nixlore.dev>
References: <118312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118312#issuecomment-813000589
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several hdf5-related (#117584) failures:
- pandas
- vigra https://github.com/ukoethe/vigra/issues/476

The cause is the API change (https://github.com/HDFGroup/hdf5/issues/2).
