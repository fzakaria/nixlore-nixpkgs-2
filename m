From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enable automerge in GitHub settings?
Date: Wed, 17 Feb 2021 01:29:32 +0000
Message-ID: <113354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113354
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub repos recently gained a setting that you can enable to show a button for [automatically merging PRs when CI passes](https://github.blog/changelog/2020-12-16-pull-request-auto-merge-public-beta/).

It would be nice to turn this on in Nixpkgs.  

## What is this setting?

In the "Merge Button" GitHub settings, there is a option "Allow auto-merge":

![image](https://user-images.githubusercontent.com/64804/108141578-59c93380-7107-11eb-9c6d-7adfcaa1a5f8.png)

If you tick this, then you get a new "Enable auto-merge" button on the PR screen:

![image](https://user-images.githubusercontent.com/64804/108143077-5be0c180-710a-11eb-8467-e8af54b62e79.png)

If you click this button, then the PR will automatically be merged after CI passes.

## Why is this useful?

Sometimes I'll make small changes to PRs submitted by other users (usually just adding comments).  I'd like to immediately merge in these PRs, but just to be safe I wait for ofborg to make sure the PR still evaluates.  I have to keep the github tab open and remember to check on it in a few minutes.  This is somewhat annoying.

If we had the automerge option enabled, I could just click "Enable auto-merge" and close the browser tab.

## Who could enable this?

It looks like an Admin would be needed to enable this.  Possibly someone like @domenkozar or @peti?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113354
