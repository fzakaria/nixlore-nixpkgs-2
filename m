From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 16 Oct 2023 13:43:37 +0000
Message-ID: <231065.c1764514764@nixpkgs.nixlore.dev>
In-Reply-To: <231065@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#issuecomment-1764514764
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually the intention of a NixOS module is to make consumption as easy as possible for the majority of cases.
There are very few reasons that people would want to use an external MongoDB for this ephemeral configuration store (it gets cleared and repopulated on each start!).
If someone wants this, we can still add an option to disable ferretdb later.
Meanwhile, without some MongoDB implementation, fastnetmon-advanced won't be able to start, so it is an essential dependency that each user needs.
