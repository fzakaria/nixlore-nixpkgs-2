From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sd-image: make firmware partition reproducible, sd-image, dvd-image: get rid of faketime related warnings
Date: Sat, 12 Feb 2022 13:10:15 +0000
Message-ID: <158967.c1037221799@nixpkgs.nixlore.dev>
In-Reply-To: <158967@nixpkgs.nixlore.dev>
References: <158967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158967#issuecomment-1037221799
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! FYI, next dosfstools release will support SOURCE_DATE_EPOCH (for reproducibility). And I think fatsort can be an alternative to carefully copying files in order into the image.
