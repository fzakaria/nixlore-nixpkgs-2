From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metawear: init at 1.0.8
Date: Fri, 07 Jul 2023 17:30:11 +0000
Message-ID: <238630.c1625723643@nixpkgs.nixlore.dev>
In-Reply-To: <238630@nixpkgs.nixlore.dev>
References: <238630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238630#issuecomment-1625723643
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

> I was more asking in the direction if we can unvendor that and use ours?

Just changed it, gcc11 -> gcc, unvendored their version of nlohmann_json and using nixpkgs's nlohmann_json.
