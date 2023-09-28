From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Thu, 28 Sep 2023 22:10:29 +0000
Message-ID: <244803.c1740067847@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-1740067847
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't that solved by my comment?

Possibly, I haven't tested it yet. Did you run all tests of all dependencies to see whether any of these fails due to the different protobuf version? protobuf is known to cause issues when changing major versions, so I'm not immediately sure that all dependencies support it.
