From: "sevenautumns" <sevenautumns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgourou: init at 0.8.1
Date: Wed, 22 Mar 2023 14:52:53 +0000
Message-ID: <222537.c1479713005@nixpkgs.nixlore.dev>
In-Reply-To: <222537@nixpkgs.nixlore.dev>
References: <222537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222537#issuecomment-1479713005
X-GitHub-Login: sevenautumns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sadly I don't own any ADEPT DRM protected files, so I can't confirm all binaries are working as intended. The PR looks fine otherwise.

This can easily be tested with adobe's [free sample books](https://www.adobe.com/solutions/ebook/digital-editions/sample-ebook-library.html)  
Here simply download any ebook provided as an `acsm` file. 
(For example "The Adventures of Sherlock Holmes")

```sh
# Use an anonymous user and generate .adept folder
adept_activate --anonymous
# Download epub file through acsm
acsmdownloader ~/Downloads/URLLink.acsm
# Remove DRM
adept_remove The\ Adventures\ of\ Sherlock\ Holmes.epub
# Next remove will fail
adept_remove The\ Adventures\ of\ Sherlock\ Holmes.epub
```
