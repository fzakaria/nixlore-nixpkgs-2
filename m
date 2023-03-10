From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd: rework configuration flags
Date: Fri, 10 Mar 2023 12:44:08 +0000
Message-ID: <220476.c1463752887@nixpkgs.nixlore.dev>
In-Reply-To: <220476@nixpkgs.nixlore.dev>
References: <220476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220476#issuecomment-1463752887
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason why not to enable ALL hardware platforms / adapters?

If there is, at least we can enable the ones most used, so the default in `hardwareSupport ? []` is not empty, but can be still overridden.
