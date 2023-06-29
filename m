From: "MtFBella109" <MtFBella109@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: (Pop!_OS) COSMIC Epoch Desktop Environment
Date: Thu, 29 Jun 2023 18:27:34 +0000
Message-ID: <199563.c1613607780@nixpkgs.nixlore.dev>
In-Reply-To: <199563@nixpkgs.nixlore.dev>
References: <199563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199563#issuecomment-1613607780
X-GitHub-Login: MtFBella109
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build the cosmic-settings package. But everytime I get the following Error: error: builder for '/nix/store/c3bzrzvxqpkdr4mgasqn6ngwpfzdswhg-cargo-package-0.0.1.drv' failed with exit code 101;
       last 10 log lines:
       >   --> app/src/app.rs:13:45
       >    |
       > 13 |         event::wayland::{self, WindowEvent, WindowState},
       >    |                                             ^^^^^^^^^^^ no `WindowState` in `event::wayland`
       >    |
       >    = help: consider importing this variant instead:
       >            crate::Message::WindowState
       >
       > For more information about this error, try `rustc --explain E0432`.
       > error: could not compile `cosmic-settings` (bin "cosmic-settings") due to previous error
       For full logs, run 'nix log /nix/store/c3bzrzvxqpkdr4mgasqn6ngwpfzdswhg-cargo-package-0.0.1.drv'.

And this is the flake.nix I used: https://pastebin.com/62xfL0xW. I'm not exactly sure if it's an Error with the flake or really an Error with Rust
