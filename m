From: "h3ndrik" <h3ndrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 19 Mar 2024 13:25:11 +0000
Message-ID: <216245.c2007171604@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-2007171604
X-GitHub-Login: h3ndrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hey, I've ran `sudo howdy add -U h3ndrik`~~

~~And now it's sitting there using 100% of one CPU core since 45 minutes. Is that normal behaviour? The IR emitter briefly turned on and it seemed like it took a picture. (Also `sudo howdy test` and `sudo howdy snapshot` were fine.)~~

```
No face model folder found, creating one
Adding face model for the user h3ndrik
Enter a label for this new model [Model #0]: 

Please look straight into the camera
```

**Edit: Nevermind.** A restart of the computer fixed that.

**Edit2:** I modified the pam.nix to make it work on NixOS 23.11. Works fine on a Dell 7390. Thank you for this. LGTM
