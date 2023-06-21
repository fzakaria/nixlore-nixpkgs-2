From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.metawear: init at 1.0.8
Date: Wed, 21 Jun 2023 17:39:54 +0000
Message-ID: <238630.c1601304070@nixpkgs.nixlore.dev>
In-Reply-To: <238630@nixpkgs.nixlore.dev>
References: <238630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238630#issuecomment-1601304070
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are they vendoring nlohman json?

Looks like it's a dependency for their sensor firmware

https://github.com/mbientlab/MetaWear-SDK-Cpp/blob/f67699e5c7eb64401a68157f553f9585e3857a6a/src/metawear/dfu/cpp/file_operations.cpp#L10
