From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Bruno
Date: Tue, 03 Oct 2023 08:48:57 +0000
Message-ID: <258765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258765
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

From their homepage:

> Bruno is a new and innovative open source API client, aimed at revolutionizing the status quo represented by Postman, Insomnia and similar tools out t[here](https://github.com/usebruno/bruno/discussions/269).
>
> Bruno stores your collections directly in a folder on your filesystem. We use a plain text markup language, Bru, to save information about API requests.
>
> You can use git or any version control of your choice to collaborate over your API collections.
> 
> Bruno is offline-only. There are no plans to add cloud-sync to Bruno, ever. We value your data privacy and believe it should stay on your device. Read our long-term vision here.**Metadata**

It's similar to Postman but stores all api requests locally, without vendor lock in or complicated set up.

Looks like an electron app, should be relatively easy to package. We could also patch the appimage they provide.

* homepage URL: https://www.usebruno.com/
* source URL: https://github.com/usebruno/bruno
* license: MIT
* platforms: being an electron app, everything that's supported by electron

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258765
