From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inboxer: 1.2.1 -> 1.3.2
Date: Thu, 26 Nov 2020 08:02:42 +0000
Message-ID: <104183.c734139616@nixpkgs.nixlore.dev>
In-Reply-To: <104183@nixpkgs.nixlore.dev>
References: <104183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104183#issuecomment-734139616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This project is not maintained anymore. This project doesn't implement Inbox desktop experience, it just used to use Inbox web version packaged as a desktop app. Since Inbox is closed this project has to be closed as well. It just cannot operate normally without Inbox.

See https://github.com/denysdovhan/inboxer/issues/101

> What is the benefit of that? 

It keeps nixpkgs clean of packages which definitely are not going to work cause they are broken.

> The program itself warns the user that it now uses gmail instead of inbox and the package will not have further maintenance effort, right?

The project was about using Inbox as a desktop program which it can't do anymore. It would only make sense to remove it.
