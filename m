From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added out-of-date package reports to github templates
Date: Fri, 13 Nov 2020 18:06:52 +0000
Message-ID: <100482.c726927527@nixpkgs.nixlore.dev>
In-Reply-To: <100482@nixpkgs.nixlore.dev>
References: <100482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100482#issuecomment-726927527
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! sorry for the delay, I had a lot of personal work.
Here is my research so far:
You have to use templates, else, the tag will not be set except if the person making the issue has the priviledge to do so.
You cannot use templates and the body prefilling else [it will erase the body and replace it](https://github.com/NixOS/nixpkgs/issues/new?assignees=&labels=0.kind%3A+packaging+request&template=packaging_request.md&title=title&body=body):
The title can be changed without any problems while using templates.
The body can be generated following the template and prefilled, but it will be a very long url and if the github template is changed, the change should be reflected on the website's code and vise-versa...
I could maintain that however.
Furthermore, this is maybe a conversation that should be on the website issue board instead of here as it doesn't impact this PR.
@jtojnar could you review this PR and tell me if I have something to modify or approve it?
