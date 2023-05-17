From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Wed, 17 May 2023 13:55:27 +0000
Message-ID: <226088.c1551445130@nixpkgs.nixlore.dev>
In-Reply-To: <226088@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#issuecomment-1551445130
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by "doesn't work"? Do you mean that it is essentially ignored?

```
error: The option `services.syncthing.settings.folders.share.versioning.params' does not exist. Definition values:
       - In `/nix/store/4waix1crf1vadmk5dc1yqsbn7zxkdr4x-source/modules/nixos/syncthing.nix':
           {
             cleanoutDays = "7";
           }
```

```
error: A definition for option `services.syncthing.settings.options.crashReportingEnabled' is not of type `JSON value'. Definition values:
       - In `/nix/store/l7165dvk51aahr3bglq8pi6idgh9qwj2-source/modules/nixos/syncthing.nix': false
```
