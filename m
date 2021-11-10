From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fastlane on osX
Date: Wed, 10 Nov 2021 19:41:07 +0000
Message-ID: <144471.c965680372@nixpkgs.nixlore.dev>
In-Reply-To: <144471@nixpkgs.nixlore.dev>
References: <144471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144471#issuecomment-965680372
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you installing fastlane globally and running it interactively, or are you calling it inside of a nix build?  What's the relevant part of your fastfile that it's running?

If you don't feel comfortable sharing those parts of your project, a minimum reproduction of the error would be very useful.  I am not able to reproduce it locally.

```
% nix run nixpkgs#fastlane         
[✔] 🚀 
[11:39:54]: ----------------------------------------
[11:39:54]: --- Step: Verifying fastlane version ---
[11:39:54]: ----------------------------------------
[11:39:54]: Your fastlane version 2.171.0 matches the minimum requirement of 2.141.0  ✅
[11:39:54]: ------------------------------
[11:39:54]: --- Step: default_platform ---
[11:39:54]: ------------------------------
[11:39:54]: Welcome to fastlane! Here's what your app is set up to do:
+--------+------------------------------+------------------------------+
|                        Available lanes to run                        |
+--------+------------------------------+------------------------------+
| Number | Lane Name                    | Description                  |
+--------+------------------------------+------------------------------+
# etc, etc
```
