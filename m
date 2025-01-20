From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium not getting a correct QT backend support
Date: Mon, 20 Jan 2025 01:26:24 +0000
Message-ID: <228751.c2601142899@nixpkgs.nixlore.dev>
In-Reply-To: <228751@nixpkgs.nixlore.dev>
References: <228751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228751#issuecomment-2601142899
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright! To fix this with Google Chrome, all it takes is to add qtbase and wrapQTAppsHook to the args, and put qtbase on buildInputs and wrapQTAppsHook on nativeBuildInputs. I assume it'll be similar on Chromium and the rest of the chromium based browsers.
