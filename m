From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] python310Packages.pylint: 2.13.5 -> 2.14.0
Date: Wed, 01 Jun 2022 16:35:59 +0000
Message-ID: <175773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
```
python3.10-pylint> =================================== FAILURES ===================================
python3.10-pylint> _ TestCallbackOptions.test_output_of_callback_options[command0-Emittable messages with current interpreter:] _
python3.10-pylint> [gw4] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> command = ['--rcfile=/build/source/pylint/testutils/testing_pylintrc', '--list-msgs']
python3.10-pylint> expected = 'Emittable messages with current interpreter:'
python3.10-pylint>     @staticmethod
python3.10-pylint>     @pytest.mark.parametrize(
python3.10-pylint>         "command,expected",
python3.10-pylint>         [
python3.10-pylint>             (["--list-msgs"], "Emittable messages with current interpreter:"),
python3.10-pylint>             (["--list-msgs-enabled"], "Enabled messages:"),
python3.10-pylint>             (["--list-groups"], "nonascii-checker"),
python3.10-pylint>             (["--list-conf-levels"], "Confidence(name='HIGH', description="),
python3.10-pylint>             (["--list-extensions"], "pylint.extensions.empty_comment"),
python3.10-pylint>             (["--full-documentation"], "Pylint global options and switches"),
python3.10-pylint>             (["--long-help"], "Environment variables:"),
python3.10-pylint>         ],
python3.10-pylint>     )
python3.10-pylint>     def test_output_of_callback_options(command: list[str], expected: str) -> None:
python3.10-pylint>         """Test whether certain strings are in the output of a callback command."""
python3.10-pylint>         command = _add_rcfile_default_pylintrc(command)
python3.10-pylint>         process = subprocess.run(
python3.10-pylint>             [sys.executable, "-m", "pylint"] + command,
python3.10-pylint>             capture_output=True,
python3.10-pylint>             encoding="utf-8",
python3.10-pylint>             check=False,
python3.10-pylint>         )
python3.10-pylint> >       assert expected in process.stdout
python3.10-pylint> E       AssertionError: assert 'Emittable messages with current interpreter:' in ''
python3.10-pylint> E        +  where '' = CompletedProcess(args=['/nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10', '-m', 'pylint', '-...ageError(error_msg)\npylint.exceptions.UnknownMessageError: No such message id or symbol \'c-extension-no-member\'.\n').stdout
python3.10-pylint> tests/test_self.py:1375: AssertionError
python3.10-pylint> _ TestCallbackOptions.test_output_of_callback_options[command1-Enabled messages:] _
python3.10-pylint> [gw4] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> command = ['--rcfile=/build/source/pylint/testutils/testing_pylintrc', '--list-msgs-enabled']
python3.10-pylint> expected = 'Enabled messages:'
python3.10-pylint>     @staticmethod
python3.10-pylint>     @pytest.mark.parametrize(
python3.10-pylint>         "command,expected",
python3.10-pylint>         [
python3.10-pylint>             (["--list-msgs"], "Emittable messages with current interpreter:"),
python3.10-pylint>             (["--list-msgs-enabled"], "Enabled messages:"),
python3.10-pylint>             (["--list-groups"], "nonascii-checker"),
python3.10-pylint>             (["--list-conf-levels"], "Confidence(name='HIGH', description="),
python3.10-pylint>             (["--list-extensions"], "pylint.extensions.empty_comment"),
python3.10-pylint>             (["--full-documentation"], "Pylint global options and switches"),
python3.10-pylint>             (["--long-help"], "Environment variables:"),
python3.10-pylint>         ],
python3.10-pylint>     )
python3.10-pylint>     def test_output_of_callback_options(command: list[str], expected: str) -> None:
python3.10-pylint>         """Test whether certain strings are in the output of a callback command."""
python3.10-pylint>         command = _add_rcfile_default_pylintrc(command)
python3.10-pylint>         process = subprocess.run(
python3.10-pylint>             [sys.executable, "-m", "pylint"] + command,
python3.10-pylint>             capture_output=True,
python3.10-pylint>             encoding="utf-8",
python3.10-pylint>             check=False,
python3.10-pylint>         )
python3.10-pylint> >       assert expected in process.stdout
python3.10-pylint> E       AssertionError: assert 'Enabled messages:' in ''
python3.10-pylint> E        +  where '' = CompletedProcess(args=['/nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10', '-m', 'pylint', '-...ageError(error_msg)\npylint.exceptions.UnknownMessageError: No such message id or symbol \'c-extension-no-member\'.\n').stdout
python3.10-pylint> tests/test_self.py:1375: AssertionError
python3.10-pylint> _ TestCallbackOptions.test_output_of_callback_options[command2-nonascii-checker] _
python3.10-pylint> [gw4] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> command = ['--rcfile=/build/source/pylint/testutils/testing_pylintrc', '--list-groups']
python3.10-pylint> expected = 'nonascii-checker'
python3.10-pylint>     @staticmethod
python3.10-pylint>     @pytest.mark.parametrize(
python3.10-pylint>         "command,expected",
python3.10-pylint>         [
python3.10-pylint>             (["--list-msgs"], "Emittable messages with current interpreter:"),
python3.10-pylint>             (["--list-msgs-enabled"], "Enabled messages:"),
python3.10-pylint>             (["--list-groups"], "nonascii-checker"),
python3.10-pylint>             (["--list-conf-levels"], "Confidence(name='HIGH', description="),
python3.10-pylint>             (["--list-extensions"], "pylint.extensions.empty_comment"),
python3.10-pylint>             (["--full-documentation"], "Pylint global options and switches"),
python3.10-pylint>             (["--long-help"], "Environment variables:"),
python3.10-pylint>         ],
python3.10-pylint>     )
python3.10-pylint>     def test_output_of_callback_options(command: list[str], expected: str) -> None:
python3.10-pylint>         """Test whether certain strings are in the output of a callback command."""
python3.10-pylint>         command = _add_rcfile_default_pylintrc(command)
python3.10-pylint>         process = subprocess.run(
python3.10-pylint>             [sys.executable, "-m", "pylint"] + command,
python3.10-pylint>             capture_output=True,
python3.10-pylint>             encoding="utf-8",
python3.10-pylint>             check=False,
python3.10-pylint>         )
python3.10-pylint> >       assert expected in process.stdout
python3.10-pylint> E       AssertionError: assert 'nonascii-checker' in ''
python3.10-pylint> E        +  where '' = CompletedProcess(args=['/nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10', '-m', 'pylint', '-...ageError(error_msg)\npylint.exceptions.UnknownMessageError: No such message id or symbol \'c-extension-no-member\'.\n').stdout
python3.10-pylint> tests/test_self.py:1375: AssertionError
python3.10-pylint> _ TestCallbackOptions.test_output_of_callback_options[command3-Confidence(name='HIGH', description=] _
python3.10-pylint> [gw4] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> command = ['--rcfile=/build/source/pylint/testutils/testing_pylintrc', '--list-conf-levels']
python3.10-pylint> expected = "Confidence(name='HIGH', description="
python3.10-pylint>     @staticmethod
python3.10-pylint>     @pytest.mark.parametrize(
python3.10-pylint>         "command,expected",
python3.10-pylint>         [
python3.10-pylint>             (["--list-msgs"], "Emittable messages with current interpreter:"),
python3.10-pylint>             (["--list-msgs-enabled"], "Enabled messages:"),
python3.10-pylint>             (["--list-groups"], "nonascii-checker"),
python3.10-pylint>             (["--list-conf-levels"], "Confidence(name='HIGH', description="),
python3.10-pylint>             (["--list-extensions"], "pylint.extensions.empty_comment"),
python3.10-pylint>             (["--full-documentation"], "Pylint global options and switches"),
python3.10-pylint>             (["--long-help"], "Environment variables:"),
python3.10-pylint>         ],
python3.10-pylint>     )
python3.10-pylint>     def test_output_of_callback_options(command: list[str], expected: str) -> None:
python3.10-pylint>         """Test whether certain strings are in the output of a callback command."""
python3.10-pylint>         command = _add_rcfile_default_pylintrc(command)
python3.10-pylint>         process = subprocess.run(
python3.10-pylint>             [sys.executable, "-m", "pylint"] + command,
python3.10-pylint>             capture_output=True,
python3.10-pylint>             encoding="utf-8",
python3.10-pylint>             check=False,
python3.10-pylint>         )
python3.10-pylint> >       assert expected in process.stdout
python3.10-pylint> E       assert "Confidence(name='HIGH', description=" in ''
python3.10-pylint> E        +  where '' = CompletedProcess(args=['/nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10', '-m', 'pylint', '-...ageError(error_msg)\npylint.exceptions.UnknownMessageError: No such message id or symbol \'c-extension-no-member\'.\n').stdout
python3.10-pylint> tests/test_self.py:1375: AssertionError
python3.10-pylint> _ TestCallbackOptions.test_output_of_callback_options[command4-pylint.extensions.empty_comment] _
python3.10-pylint> [gw4] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> command = ['--rcfile=/build/source/pylint/testutils/testing_pylintrc', '--list-extensions']
python3.10-pylint> expected = 'pylint.extensions.empty_comment'
python3.10-pylint>     @staticmethod
python3.10-pylint>     @pytest.mark.parametrize(
python3.10-pylint>         "command,expected",
python3.10-pylint>         [
python3.10-pylint>             (["--list-msgs"], "Emittable messages with current interpreter:"),
python3.10-pylint>             (["--list-msgs-enabled"], "Enabled messages:"),
python3.10-pylint>             (["--list-groups"], "nonascii-checker"),
python3.10-pylint>             (["--list-conf-levels"], "Confidence(name='HIGH', description="),
python3.10-pylint>             (["--list-extensions"], "pylint.extensions.empty_comment"),
python3.10-pylint>             (["--full-documentation"], "Pylint global options and switches"),
python3.10-pylint>             (["--long-help"], "Environment variables:"),
python3.10-pylint>         ],
python3.10-pylint>     )
python3.10-pylint>     def test_output_of_callback_options(command: list[str], expected: str) -> None:
python3.10-pylint>         """Test whether certain strings are in the output of a callback command."""
python3.10-pylint>         command = _add_rcfile_default_pylintrc(command)
python3.10-pylint>         process = subprocess.run(
python3.10-pylint>             [sys.executable, "-m", "pylint"] + command,
python3.10-pylint>             capture_output=True,
python3.10-pylint>             encoding="utf-8",
python3.10-pylint>             check=False,
python3.10-pylint>         )
python3.10-pylint> >       assert expected in process.stdout
python3.10-pylint> E       AssertionError: assert 'pylint.extensions.empty_comment' in ''
python3.10-pylint> E        +  where '' = CompletedProcess(args=['/nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10', '-m', 'pylint', '-...ageError(error_msg)\npylint.exceptions.UnknownMessageError: No such message id or symbol \'c-extension-no-member\'.\n').stdout
python3.10-pylint> tests/test_self.py:1375: AssertionError
python3.10-pylint> _ TestCallbackOptions.test_output_of_callback_options[command5-Pylint global options and switches] _
python3.10-pylint> [gw4] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> command = ['--rcfile=/build/source/pylint/testutils/testing_pylintrc', '--full-documentation']
python3.10-pylint> expected = 'Pylint global options and switches'
python3.10-pylint>     @staticmethod
python3.10-pylint>     @pytest.mark.parametrize(
python3.10-pylint>         "command,expected",
python3.10-pylint>         [
python3.10-pylint>             (["--list-msgs"], "Emittable messages with current interpreter:"),
python3.10-pylint>             (["--list-msgs-enabled"], "Enabled messages:"),
python3.10-pylint>             (["--list-groups"], "nonascii-checker"),
python3.10-pylint>             (["--list-conf-levels"], "Confidence(name='HIGH', description="),
python3.10-pylint>             (["--list-extensions"], "pylint.extensions.empty_comment"),
python3.10-pylint>             (["--full-documentation"], "Pylint global options and switches"),
python3.10-pylint>             (["--long-help"], "Environment variables:"),
python3.10-pylint>         ],
python3.10-pylint>     )
python3.10-pylint>     def test_output_of_callback_options(command: list[str], expected: str) -> None:
python3.10-pylint>         """Test whether certain strings are in the output of a callback command."""
python3.10-pylint>         command = _add_rcfile_default_pylintrc(command)
python3.10-pylint>         process = subprocess.run(
python3.10-pylint>             [sys.executable, "-m", "pylint"] + command,
python3.10-pylint>             capture_output=True,
python3.10-pylint>             encoding="utf-8",
python3.10-pylint>             check=False,
python3.10-pylint>         )
python3.10-pylint> >       assert expected in process.stdout
python3.10-pylint> E       AssertionError: assert 'Pylint global options and switches' in ''
python3.10-pylint> E        +  where '' = CompletedProcess(args=['/nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10', '-m', 'pylint', '-...ageError(error_msg)\npylint.exceptions.UnknownMessageError: No such message id or symbol \'c-extension-no-member\'.\n').stdout
python3.10-pylint> tests/test_self.py:1375: AssertionError
python3.10-pylint> _ TestCallbackOptions.test_output_of_callback_options[command6-Environment variables:] _
python3.10-pylint> [gw4] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> command = ['--rcfile=/build/source/pylint/testutils/testing_pylintrc', '--long-help']
python3.10-pylint> expected = 'Environment variables:'
python3.10-pylint>     @staticmethod
python3.10-pylint>     @pytest.mark.parametrize(
python3.10-pylint>         "command,expected",
python3.10-pylint>         [
python3.10-pylint>             (["--list-msgs"], "Emittable messages with current interpreter:"),
python3.10-pylint>             (["--list-msgs-enabled"], "Enabled messages:"),
python3.10-pylint>             (["--list-groups"], "nonascii-checker"),
python3.10-pylint>             (["--list-conf-levels"], "Confidence(name='HIGH', description="),
python3.10-pylint>             (["--list-extensions"], "pylint.extensions.empty_comment"),
python3.10-pylint>             (["--full-documentation"], "Pylint global options and switches"),
python3.10-pylint>             (["--long-help"], "Environment variables:"),
python3.10-pylint>         ],
python3.10-pylint>     )
python3.10-pylint>     def test_output_of_callback_options(command: list[str], expected: str) -> None:
python3.10-pylint>         """Test whether certain strings are in the output of a callback command."""
python3.10-pylint>         command = _add_rcfile_default_pylintrc(command)
python3.10-pylint>         process = subprocess.run(
python3.10-pylint>             [sys.executable, "-m", "pylint"] + command,
python3.10-pylint>             capture_output=True,
python3.10-pylint>             encoding="utf-8",
python3.10-pylint>             check=False,
python3.10-pylint>         )
python3.10-pylint> >       assert expected in process.stdout
python3.10-pylint> E       AssertionError: assert 'Environment variables:' in ''
python3.10-pylint> E        +  where '' = CompletedProcess(args=['/nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10', '-m', 'pylint', '-...ageError(error_msg)\npylint.exceptions.UnknownMessageError: No such message id or symbol \'c-extension-no-member\'.\n').stdout
python3.10-pylint> tests/test_self.py:1375: AssertionError
python3.10-pylint> _____ TestCallbackOptions.test_help_msg[args0-:unreachable (W0101)-False] ______
python3.10-pylint> [gw4] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> args = ['--rcfile=/build/source/pylint/testutils/testing_pylintrc', '--help-msg', 'W0101']
python3.10-pylint> expected = ':unreachable (W0101)', error = False
python3.10-pylint>     @staticmethod
python3.10-pylint>     @pytest.mark.parametrize(
python3.10-pylint>         "args,expected,error",
python3.10-pylint>         [
python3.10-pylint>             [["--help-msg", "W0101"], ":unreachable (W0101)", False],
python3.10-pylint>             [["--help-msg", "WX101"], "No such message id", False],
python3.10-pylint>             [["--help-msg"], "--help-msg: expected at least one argumen", True],
python3.10-pylint>         ],
python3.10-pylint>     )
python3.10-pylint>     def test_help_msg(args: list[str], expected: str, error: bool) -> None:
python3.10-pylint>         """Test the --help-msg flag."""
python3.10-pylint>         args = _add_rcfile_default_pylintrc(args)
python3.10-pylint>         process = subprocess.run(
python3.10-pylint>             [sys.executable, "-m", "pylint"] + args,
python3.10-pylint>             capture_output=True,
python3.10-pylint>             encoding="utf-8",
python3.10-pylint>             check=False,
python3.10-pylint>         )
python3.10-pylint>         if error:
python3.10-pylint>             result = process.stderr
python3.10-pylint>         else:
python3.10-pylint>             result = process.stdout
python3.10-pylint> >       assert expected in result
python3.10-pylint> E       AssertionError: assert ':unreachable (W0101)' in ''
python3.10-pylint> tests/test_self.py:1399: AssertionError
python3.10-pylint> ______ TestCallbackOptions.test_help_msg[args1-No such message id-False] _______
python3.10-pylint> [gw4] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> args = ['--rcfile=/build/source/pylint/testutils/testing_pylintrc', '--help-msg', 'WX101']
python3.10-pylint> expected = 'No such message id', error = False
python3.10-pylint>     @staticmethod
python3.10-pylint>     @pytest.mark.parametrize(
python3.10-pylint>         "args,expected,error",
python3.10-pylint>         [
python3.10-pylint>             [["--help-msg", "W0101"], ":unreachable (W0101)", False],
python3.10-pylint>             [["--help-msg", "WX101"], "No such message id", False],
python3.10-pylint>             [["--help-msg"], "--help-msg: expected at least one argumen", True],
python3.10-pylint>         ],
python3.10-pylint>     )
python3.10-pylint>     def test_help_msg(args: list[str], expected: str, error: bool) -> None:
python3.10-pylint>         """Test the --help-msg flag."""
python3.10-pylint>         args = _add_rcfile_default_pylintrc(args)
python3.10-pylint>         process = subprocess.run(
python3.10-pylint>             [sys.executable, "-m", "pylint"] + args,
python3.10-pylint>             capture_output=True,
python3.10-pylint>             encoding="utf-8",
python3.10-pylint>             check=False,
python3.10-pylint>         )
python3.10-pylint>         if error:
python3.10-pylint>             result = process.stderr
python3.10-pylint>         else:
python3.10-pylint>             result = process.stdout
python3.10-pylint> >       assert expected in result
python3.10-pylint> E       AssertionError: assert 'No such message id' in ''
python3.10-pylint> tests/test_self.py:1399: AssertionError
python3.10-pylint> _ TestCallbackOptions.test_help_msg[args2---help-msg: expected at least one argumen-True] _
python3.10-pylint> [gw4] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> args = ['--rcfile=/build/source/pylint/testutils/testing_pylintrc', '--help-msg']
python3.10-pylint> expected = '--help-msg: expected at least one argumen', error = True
python3.10-pylint>     @staticmethod
python3.10-pylint>     @pytest.mark.parametrize(
python3.10-pylint>         "args,expected,error",
python3.10-pylint>         [
python3.10-pylint>             [["--help-msg", "W0101"], ":unreachable (W0101)", False],
python3.10-pylint>             [["--help-msg", "WX101"], "No such message id", False],
python3.10-pylint>             [["--help-msg"], "--help-msg: expected at least one argumen", True],
python3.10-pylint>         ],
python3.10-pylint>     )
python3.10-pylint>     def test_help_msg(args: list[str], expected: str, error: bool) -> None:
python3.10-pylint>         """Test the --help-msg flag."""
python3.10-pylint>         args = _add_rcfile_default_pylintrc(args)
python3.10-pylint>         process = subprocess.run(
python3.10-pylint>             [sys.executable, "-m", "pylint"] + args,
python3.10-pylint>             capture_output=True,
python3.10-pylint>             encoding="utf-8",
python3.10-pylint>             check=False,
python3.10-pylint>         )
python3.10-pylint>         if error:
python3.10-pylint>             result = process.stderr
python3.10-pylint>         else:
python3.10-pylint>             result = process.stdout
python3.10-pylint> >       assert expected in result
python3.10-pylint> E       assert '--help-msg: expected at least one argumen' in "Problem importing module variables.py: Unable to find module for /build/source/pylint/checkers/variables.py in /nix/s...essageError(error_msg)\npylint.exceptions.UnknownMessageError: No such message id or symbol 'c-extension-no-member'.\n"
python3.10-pylint> tests/test_self.py:1399: AssertionError
python3.10-pylint> ___________________ TestCallbackOptions.test_generate_rcfile ___________________
python3.10-pylint> [gw4] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> @staticmethod
python3.10-pylint>     def test_generate_rcfile() -> None:
python3.10-pylint>         """Test the --generate-rcfile flag."""
python3.10-pylint>         args = _add_rcfile_default_pylintrc(["--generate-rcfile"])
python3.10-pylint>         process = subprocess.run(
python3.10-pylint>             [sys.executable, "-m", "pylint"] + args,
python3.10-pylint>             capture_output=True,
python3.10-pylint>             encoding="utf-8",
python3.10-pylint>             check=False,
python3.10-pylint>         )
python3.10-pylint> >       assert "[MAIN]" in process.stdout
python3.10-pylint> E       AssertionError: assert '[MAIN]' in ''
python3.10-pylint> E        +  where '' = CompletedProcess(args=['/nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10', '-m', 'pylint', '-...ageError(error_msg)\npylint.exceptions.UnknownMessageError: No such message id or symbol \'c-extension-no-member\'.\n').stdout
python3.10-pylint> tests/test_self.py:1411: AssertionError
python3.10-pylint> ________________ TestCallbackOptions.test_generate_toml_config _________________
python3.10-pylint> [gw4] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> @staticmethod
python3.10-pylint>     def test_generate_toml_config() -> None:
python3.10-pylint>         """Test the --generate-toml-config flag."""
python3.10-pylint>         args = _add_rcfile_default_pylintrc(
python3.10-pylint>             [
python3.10-pylint>                 "--preferred-modules=a:b",
python3.10-pylint>                 "--generate-toml-config",
python3.10-pylint>             ]
python3.10-pylint>         )
python3.10-pylint>         process = subprocess.run(
python3.10-pylint>             [sys.executable, "-m", "pylint"] + args,
python3.10-pylint>             capture_output=True,
python3.10-pylint>             encoding="utf-8",
python3.10-pylint>             check=False,
python3.10-pylint>         )
python3.10-pylint> >       assert "[tool.pylint.main]" in process.stdout
python3.10-pylint> E       AssertionError: assert '[tool.pylint.main]' in ''
python3.10-pylint> E        +  where '' = CompletedProcess(args=['/nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10', '-m', 'pylint', '-...ageError(error_msg)\npylint.exceptions.UnknownMessageError: No such message id or symbol \'c-extension-no-member\'.\n').stdout
python3.10-pylint> tests/test_self.py:1472: AssertionError
python3.10-pylint> _______________________ test_invocation_of_pylint_config _______________________
python3.10-pylint> [gw6] linux -- Python 3.10.4 /nix/store/40n9pd613v8fc3x39yjrgs1i7d4q8yl0-python3-3.10.4/bin/python3.10
python3.10-pylint> capsys = <_pytest.capture.CaptureFixture object at 0x7fffef545420>
python3.10-pylint>     def test_invocation_of_pylint_config(capsys: CaptureFixture[str]) -> None:
python3.10-pylint>         """Check that the help messages are displayed correctly."""
python3.10-pylint>         with warnings.catch_warnings():
python3.10-pylint>             warnings.filterwarnings("ignore", message="NOTE:.*", category=UserWarning)
python3.10-pylint>             with pytest.raises(SystemExit) as ex:
python3.10-pylint>                 _run_pylint_config()
python3.10-pylint>             captured = capsys.readouterr()
python3.10-pylint> >           assert captured.err.startswith("usage: pylint-config [options]")
python3.10-pylint> E           AssertionError: assert False
python3.10-pylint> E            +  where False = <built-in method startswith of str object at 0x7ffff75f4030>('usage: pylint-config [options]')
python3.10-pylint> E            +    where <built-in method startswith of str object at 0x7ffff75f4030> = ''.startswith
python3.10-pylint> E            +      where '' = CaptureResult(out='usage: pylint-config [options]\n\nSubcommands:\n  {generate}\n    generate  Generate a pylint configuration\n\n', err='').err
python3.10-pylint> tests/config/pylint_config/test_run_pylint_config.py:23: AssertionError
python3.10-pylint> =========================== short test summary info ============================
python3.10-pylint> FAILED tests/test_self.py::TestCallbackOptions::test_output_of_callback_options[command0-Emittable messages with current interpreter:]
python3.10-pylint> FAILED tests/test_self.py::TestCallbackOptions::test_output_of_callback_options[command1-Enabled messages:]
python3.10-pylint> FAILED tests/test_self.py::TestCallbackOptions::test_output_of_callback_options[command2-nonascii-checker]
python3.10-pylint> FAILED tests/test_self.py::TestCallbackOptions::test_output_of_callback_options[command3-Confidence(name='HIGH', description=]
python3.10-pylint> FAILED tests/test_self.py::TestCallbackOptions::test_output_of_callback_options[command4-pylint.extensions.empty_comment]
python3.10-pylint> FAILED tests/test_self.py::TestCallbackOptions::test_output_of_callback_options[command5-Pylint global options and switches]
python3.10-pylint> FAILED tests/test_self.py::TestCallbackOptions::test_output_of_callback_options[command6-Environment variables:]
python3.10-pylint> FAILED tests/test_self.py::TestCallbackOptions::test_help_msg[args0-:unreachable (W0101)-False]
python3.10-pylint> FAILED tests/test_self.py::TestCallbackOptions::test_help_msg[args1-No such message id-False]
python3.10-pylint> FAILED tests/test_self.py::TestCallbackOptions::test_help_msg[args2---help-msg: expected at least one argumen-True]
python3.10-pylint> FAILED tests/test_self.py::TestCallbackOptions::test_generate_rcfile
python3.10-pylint> FAILED tests/test_self.py::TestCallbackOptions::test_generate_toml_config
python3.10-pylint> FAILED tests/config/pylint_config/test_run_pylint_config.py::test_invocation_of_pylint_config
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175773
base-commit: 61fe0555bcd961a4922c01bf4a35e7dc0bb04ecc
