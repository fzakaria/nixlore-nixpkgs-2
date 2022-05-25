From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signald: 0.18.5 -> 0.20.0
Date: Wed, 25 May 2022 20:04:31 +0000
Message-ID: <174256.c1137797405@nixpkgs.nixlore.dev>
In-Reply-To: <174256@nixpkgs.nixlore.dev>
References: <174256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174256#issuecomment-1137797405
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
All critical data now stored in database

    Avatars, group images, attachments, etc are still stored on the disk for now
    None of these need to be kept around for signald to continue working

New command line flag --migrate-data tells signald to preform all required data migrations and exist
```

Sounds like manual intervention might be needed on upgrade?
