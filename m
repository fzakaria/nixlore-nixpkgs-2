From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Staging next
Date: Wed, 21 Oct 2020 12:38:39 +0000
Message-ID: <101207.c713538852@nixpkgs.nixlore.dev>
In-Reply-To: <101207@nixpkgs.nixlore.dev>
References: <101207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101207#issuecomment-713538852
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libical` regressed:
```
  The following tests FAILED:
           1 - regression (SEGFAULT)
     36 - recur (SEGFAULT)
          41 - timezones (Failed)
        45 - libical-glib-array (Failed)
       47 - libical-glib-component (Failed)
           56 - libical-glib-timezone (Failed)
```
(reproduced multiple times on two of my machines, too)
