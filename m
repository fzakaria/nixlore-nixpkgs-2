From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 113.0.5672.64 -> 113.0.5672.93
Date: Tue, 16 May 2023 18:53:09 +0000
Message-ID: <231357.c1550193798@nixpkgs.nixlore.dev>
In-Reply-To: <231357@nixpkgs.nixlore.dev>
References: <231357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231357#issuecomment-1550193798
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I've noticed that you've packaged a Windows only Chromium version. We (ungoogled-chromium) tag a patchset release for every stable version of upstream Chromium, including ones that are Windows only. It would be good if nixpkgs could stick to only package Linux releases (the update script should already take care of this)
