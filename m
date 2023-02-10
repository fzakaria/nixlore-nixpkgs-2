From: "Geometer1729" <Geometer1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Fri, 10 Feb 2023 14:14:53 +0000
Message-ID: <213983.c1425869816@nixpkgs.nixlore.dev>
In-Reply-To: <213983@nixpkgs.nixlore.dev>
References: <213983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213983#issuecomment-1425869816
X-GitHub-Login: Geometer1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue and `hardware.opengl.driSupport32Bit = true;` fixed steam for me too.
Maybe the setting should be implied by steam being enabled?
