From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systray-x: init at 0.9.2
Date: Thu, 06 Apr 2023 01:38:02 +0000
Message-ID: <224691.c1498375512@nixpkgs.nixlore.dev>
In-Reply-To: <224691@nixpkgs.nixlore.dev>
References: <224691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224691#issuecomment-1498375512
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But why a separate package Thunderbird extension is? No similar practice in nixpkgs.

The addon uses the WebExtension API's to control an external system dependent system tray application.
      Needs both the addon AND the companion app installed to work.
