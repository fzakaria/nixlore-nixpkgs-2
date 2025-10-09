From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android "Spawning emulator instances" section missing details
Date: Thu, 09 Oct 2025 20:27:33 +0000
Message-ID: <189064.c3387392394@nixpkgs.nixlore.dev>
In-Reply-To: <189064@nixpkgs.nixlore.dev>
References: <189064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189064#issuecomment-3387392394
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3. Why is app optional? Could it be made mandatory instead? It seems an emulateApp which doesn't run an emulator isn't ideal…

Having an emulated Android without a preinstalled app is still useful.
 eg. you can install an app from the Play store or by dragging and dropping an .apk on the emulator.
You can also keep the emulated system on a persistent `androidUserHome`.
