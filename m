From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: init at 0.0.6
Date: Fri, 02 Dec 2022 18:49:31 +0000
Message-ID: <200179.c1335675057@nixpkgs.nixlore.dev>
In-Reply-To: <200179@nixpkgs.nixlore.dev>
References: <200179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200179#issuecomment-1335675057
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to upload a file which crashed the application.
```
2022/12/02 19:47:35 Error: GLib-GIO: Settings schema 'org.gtk.gtk4.Settings.FileChooser' is not installed
SIGTRAP: trace trap
```
Looks like some sort of linkage to schemas is missing.
