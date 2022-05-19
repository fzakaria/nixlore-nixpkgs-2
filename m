From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] curtail: init at 1.3.0
Date: Thu, 19 May 2022 07:38:20 +0000
Message-ID: <173520.c1131346029@nixpkgs.nixlore.dev>
In-Reply-To: <173520@nixpkgs.nixlore.dev>
References: <173520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173520#issuecomment-1131346029
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't be able to launch `curtail`. Fails with
```
❯ /nix/store/xhjk27j7skafbrwbn6l54vpxqrmqxaf7-curtail-1.3.0/bin/curtail
Traceback (most recent call last):
  File "/nix/store/zm839ag6yaapyivq3h0jzi2kc0a7fivl-python3.9-pygobject-3.42.1/lib/python3.9/site-packages/gi/importer.py", line 142, in load_module
    introspection_module = get_introspection_module(namespace)
  File "/nix/store/zm839ag6yaapyivq3h0jzi2kc0a7fivl-python3.9-pygobject-3.42.1/lib/python3.9/site-packages/gi/module.py", line 257, in get_introspection_module
    module = IntrospectionModule(namespace, version)
  File "/nix/store/zm839ag6yaapyivq3h0jzi2kc0a7fivl-python3.9-pygobject-3.42.1/lib/python3.9/site-packages/gi/module.py", line 109, in __init__
    repository.require(namespace, version)
gi.RepositoryError: Typelib file for namespace 'Pango', version '1.0' not found

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/xhjk27j7skafbrwbn6l54vpxqrmqxaf7-curtail-1.3.0/bin/...curtail-wrapped-wrapped-wrapped", line 43, in <module>
    from curtail import main
  File "/nix/store/xhjk27j7skafbrwbn6l54vpxqrmqxaf7-curtail-1.3.0/share/curtail/curtail/main.py", line 23, in <module>
    from gi.repository import Gtk, Gio
  File "/nix/store/zm839ag6yaapyivq3h0jzi2kc0a7fivl-python3.9-pygobject-3.42.1/lib/python3.9/site-packages/gi/importer.py", line 144, in load_module
    raise ImportError(e)
ImportError: Typelib file for namespace 'Pango', version '1.0' not found
```
