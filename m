From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Platformio does not work with esp-idf feature
Date: Mon, 21 Jul 2025 21:07:22 +0000
Message-ID: <227230.c3098951818@nixpkgs.nixlore.dev>
In-Reply-To: <227230@nixpkgs.nixlore.dev>
References: <227230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227230#issuecomment-3098951818
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to switch back to a Docker image because with Esphome 2025.7 I now have to use the ESP-IDF framework, as Arduino framework is now unusable for most of my devices.

>The Arduino framework has grown significantly larger with recent updates, which is causing these flash memory issues.
>Switching to ESP-IDF is the best solution here because it gives us much better control over optimization
https://github.com/esphome/esphome/issues/9555

 https://community.home-assistant.io/t/update-to-2025-7-0-failed-esp32-dev-board/
