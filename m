From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass-secret-service doesn't build
Date: Fri, 05 Nov 2021 16:14:44 +0000
Message-ID: <144745.c962027589@nixpkgs.nixlore.dev>
In-Reply-To: <144745@nixpkgs.nixlore.dev>
References: <144745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144745#issuecomment-962027589
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran checkPhase in `nix develop` and cancelled the check when it hung and got these
```
========================================================== short test summary info ==========================================================
FAILED test/test_collection.py::TestCollection::test_persisted_item - Exception: could not find .gpg-id file
ERROR test/test_collection.py::TestCollection::test_create_delete_collection - Exception: could not find .gpg-id file
ERROR test/test_collection.py::TestCollection::test_properties - Exception: could not find .gpg-id file
ERROR test/test_collection.py::TestCollection::test_lock_unlock - Exception: could not find .gpg-id file
ERROR test/test_items.py::TestCollection::test_create_delete_item - Exception: could not find .gpg-id file
ERROR test/test_items.py::TestCollection::test_get_and_set_secret - Exception: could not find .gpg-id file
ERROR test/test_items.py::TestCollection::test_item_properties - Exception: could not find .gpg-id file
ERROR test/test_items.py::TestCollection::test_broken_session_path - Exception: could not find .gpg-id file
ERROR test/test_items.py::TestCollection::test_item_lookup - Exception: could not find .gpg-id file
ERROR test/test_items.py::TestCollection::test_item_in_deleted_collection - Exception: could not find .gpg-id file
ERROR test/test_items.py::TestCollection::test_replace_item - Exception: could not find .gpg-id file
!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! KeyboardInterrupt !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
```
Edit
The gpg-ID is being created in the wrong dir
