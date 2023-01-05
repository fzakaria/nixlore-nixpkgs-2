From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] home-assistant: 2022.12.9 -> 2023.1.0
Date: Thu, 05 Jan 2023 02:12:57 +0000
Message-ID: <209096.c1371669275@nixpkgs.nixlore.dev>
In-Reply-To: <209096@nixpkgs.nixlore.dev>
References: <209096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209096#issuecomment-1371669275
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build home-assistant-component-tests.config home-assistant-component-tests.google_assistant home-assistant-component-tests.govee_ble home-assistant-component-tests.unifi

homeassistant_hardware fails, because it skips all tests, nothing to worry about.
