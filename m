From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plasma5: 5.22.0 -> 5.23.1
Date: Mon, 25 Oct 2021 15:26:39 +0000
Message-ID: <139657.c951042820@nixpkgs.nixlore.dev>
In-Reply-To: <139657@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657#issuecomment-951042820
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The date bug has been ongoing, and is present in 5.22.5. It brakes `timedatectl` (it returns UTC only) as well, but `date` works fine.
