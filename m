From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moolticute: 0.52.0 -> 0.53.2
Date: Sat, 25 Dec 2021 05:00:43 +0000
Message-ID: <149389.c1000975430@nixpkgs.nixlore.dev>
In-Reply-To: <149389@nixpkgs.nixlore.dev>
References: <149389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149389#issuecomment-1000975430
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.53.0 Change log

All devices:

    Add option to save daemon logs to file

BLE:

    Resend last message if the response only contains 0xFF data
    bit flip bug fix
    do not allow empty notes
    Remove the MooltiApp compatible file option from export
    Add tutorial pages and implement moving through the tabs
    Force select bundle with shift + click instead of ctrl
    Only get credential for fallback service when it is not empty

![屏幕截图 2021-12-25 13 00 02](https://user-images.githubusercontent.com/20080233/147377804-0e06a65e-b86c-41ce-9817-389362119ee6.png)

Launches on x86_64-linux, ping me to revert if this break something
