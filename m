From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colemak-dh: init at unstable-2022-08-07
Date: Mon, 15 Aug 2022 15:27:06 +0000
Message-ID: <185664.c1215156030@nixpkgs.nixlore.dev>
In-Reply-To: <185664@nixpkgs.nixlore.dev>
References: <185664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185664#issuecomment-1215156030
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, all of them are doing it wrong. When new parts are added to phases like fixupPhase then they wouldn't be executed here and silently ignored.

With specific packages (like this one), I don't think any change to `fixupPhase` would affect them.
