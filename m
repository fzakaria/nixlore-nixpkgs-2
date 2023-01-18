From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: add option to configure bulk upload
Date: Wed, 18 Jan 2023 21:38:50 +0000
Message-ID: <209001.c1396122026@nixpkgs.nixlore.dev>
In-Reply-To: <209001@nixpkgs.nixlore.dev>
References: <209001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209001#issuecomment-1396122026
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need
```
extraOptions = {
  "bulkupload.enabled" = false;
};
```
