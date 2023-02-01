From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: add withIasl option
Date: Wed, 01 Feb 2023 06:12:40 +0000
Message-ID: <213825.c1411520635@nixpkgs.nixlore.dev>
In-Reply-To: <213825@nixpkgs.nixlore.dev>
References: <213825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213825#issuecomment-1411520635
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are adding this option but you don't specify your intention. Which advantage does this option add? Is there any platform that is missing IASL?

Sorry, I don't think this is necessary upon further inspection. I mistakenly thought that the toolchain was missing IASL, and that I needed to add a "make iasl" step to include it. I just double-checked and the toolchain does already include IASL. Closing.
