From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New Package Request: ArchiveBox
Date: Thu, 13 May 2021 15:01:06 +0000
Message-ID: <122793.c840620757@nixpkgs.nixlore.dev>
In-Reply-To: <122793@nixpkgs.nixlore.dev>
References: <122793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122793#issuecomment-840620757
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a WIP PR with django 3.2, but archivebox fails with
```
ValueError: Primary key 'django.db.models.UUIDField' referred by core.apps.CoreConfig.default_auto_field must subclass AutoField.
```
