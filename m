From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mu: 1.8.14 -> 1.10.3
Date: Thu, 06 Apr 2023 13:20:37 +0000
Message-ID: <223229.c1499054546@nixpkgs.nixlore.dev>
In-Reply-To: <223229@nixpkgs.nixlore.dev>
References: <223229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223229#issuecomment-1499054546
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, that's fine by me. I have been using this for 2 weeks with evil-collection with the following modifications (if anyone else wants to test it out):
```elisp
(defun mu4e--main-action-str (title cmd) "")
(defalias 'mu4e~view-quit-buffer 'mu4e-view-quit)
(remove-hook 'mu4e-main-mode-hook 'evil-collection-mu4e-update-main-view)
```
